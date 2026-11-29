import SceneKit
import UIKit

/// Soft HT SoftThreadMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZMBlooms(on: root)
        addJZMStems(on: root)
        addJZMLeaves(on: root)
        addJZMBees(on: root)
        addJZMDew(on: root)
        addJZMGrass(on: root)
        addJZMButterfly(on: root)
        addJZMStone(on: root)
        addJZMSoil(on: root)
        addJZMCloth(on: root)
        addJZMBase(on: root)
        addJZMShadow(on: root)
        polishSoftThreadMountBarnMossCrestMaterials(on: root)
    }

    private static func addJZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZMStems(on root: SCNNode) {
        if root.childNode(withName: "htJZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZMBees(on root: SCNNode) {
        if root.childNode(withName: "htJZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZMDew(on root: SCNNode) {
        if root.childNode(withName: "htJZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZMStone(on root: SCNNode) {
        if root.childNode(withName: "htJZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZMBase(on root: SCNNode) {
        if root.childNode(withName: "htJZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
