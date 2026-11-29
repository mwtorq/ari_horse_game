import SceneKit
import UIKit

/// Soft HT SoftCapMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXABlooms(on: root)
        addJXAStems(on: root)
        addJXALeaves(on: root)
        addJXABees(on: root)
        addJXADew(on: root)
        addJXAGrass(on: root)
        addJXAButterfly(on: root)
        addJXAStone(on: root)
        addJXASoil(on: root)
        addJXACloth(on: root)
        addJXABase(on: root)
        addJXAShadow(on: root)
        polishSoftCapMountBarnMossCrestMaterials(on: root)
    }

    private static func addJXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXAStems(on root: SCNNode) {
        if root.childNode(withName: "htJXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXABees(on root: SCNNode) {
        if root.childNode(withName: "htJXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXADew(on root: SCNNode) {
        if root.childNode(withName: "htJXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXAStone(on root: SCNNode) {
        if root.childNode(withName: "htJXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXASoil(on root: SCNNode) {
        if root.childNode(withName: "htJXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXACloth(on root: SCNNode) {
        if root.childNode(withName: "htJXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXABase(on root: SCNNode) {
        if root.childNode(withName: "htJXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
