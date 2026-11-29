import SceneKit
import UIKit

/// Soft HT SoftWreathHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFABlooms(on: root)
        addJFAStems(on: root)
        addJFALeaves(on: root)
        addJFABees(on: root)
        addJFADew(on: root)
        addJFAGrass(on: root)
        addJFAButterfly(on: root)
        addJFAStone(on: root)
        addJFASoil(on: root)
        addJFACloth(on: root)
        addJFABase(on: root)
        addJFAShadow(on: root)
        polishSoftWreathHookBarnMossCrestMaterials(on: root)
    }

    private static func addJFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFAStems(on root: SCNNode) {
        if root.childNode(withName: "htJFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFABees(on root: SCNNode) {
        if root.childNode(withName: "htJFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFADew(on root: SCNNode) {
        if root.childNode(withName: "htJFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFAStone(on root: SCNNode) {
        if root.childNode(withName: "htJFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFASoil(on root: SCNNode) {
        if root.childNode(withName: "htJFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFACloth(on root: SCNNode) {
        if root.childNode(withName: "htJFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFABase(on root: SCNNode) {
        if root.childNode(withName: "htJFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
