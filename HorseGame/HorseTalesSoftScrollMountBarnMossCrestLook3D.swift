import SceneKit
import UIKit

/// Soft HT SoftScrollMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJMBlooms(on: root)
        addJJMStems(on: root)
        addJJMLeaves(on: root)
        addJJMBees(on: root)
        addJJMDew(on: root)
        addJJMGrass(on: root)
        addJJMButterfly(on: root)
        addJJMStone(on: root)
        addJJMSoil(on: root)
        addJJMCloth(on: root)
        addJJMBase(on: root)
        addJJMShadow(on: root)
        polishSoftScrollMountBarnMossCrestMaterials(on: root)
    }

    private static func addJJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJMStems(on root: SCNNode) {
        if root.childNode(withName: "htJJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJMBees(on root: SCNNode) {
        if root.childNode(withName: "htJJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJMDew(on root: SCNNode) {
        if root.childNode(withName: "htJJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJMStone(on root: SCNNode) {
        if root.childNode(withName: "htJJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJMBase(on root: SCNNode) {
        if root.childNode(withName: "htJJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
