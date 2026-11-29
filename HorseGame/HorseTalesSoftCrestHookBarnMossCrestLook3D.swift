import SceneKit
import UIKit

/// Soft HT SoftCrestHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVABlooms(on: root)
        addJVAStems(on: root)
        addJVALeaves(on: root)
        addJVABees(on: root)
        addJVADew(on: root)
        addJVAGrass(on: root)
        addJVAButterfly(on: root)
        addJVAStone(on: root)
        addJVASoil(on: root)
        addJVACloth(on: root)
        addJVABase(on: root)
        addJVAShadow(on: root)
        polishSoftCrestHookBarnMossCrestMaterials(on: root)
    }

    private static func addJVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVAStems(on root: SCNNode) {
        if root.childNode(withName: "htJVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVABees(on root: SCNNode) {
        if root.childNode(withName: "htJVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVADew(on root: SCNNode) {
        if root.childNode(withName: "htJVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVAStone(on root: SCNNode) {
        if root.childNode(withName: "htJVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVASoil(on root: SCNNode) {
        if root.childNode(withName: "htJVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVACloth(on root: SCNNode) {
        if root.childNode(withName: "htJVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVABase(on root: SCNNode) {
        if root.childNode(withName: "htJVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
