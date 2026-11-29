import SceneKit
import UIKit

/// Soft HT SoftAwardMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAWBlooms(on: root)
        addJAWStems(on: root)
        addJAWLeaves(on: root)
        addJAWBees(on: root)
        addJAWDew(on: root)
        addJAWGrass(on: root)
        addJAWButterfly(on: root)
        addJAWStone(on: root)
        addJAWSoil(on: root)
        addJAWCloth(on: root)
        addJAWBase(on: root)
        addJAWShadow(on: root)
        polishSoftAwardMountBarnMossCrestMaterials(on: root)
    }

    private static func addJAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAWStems(on root: SCNNode) {
        if root.childNode(withName: "htJAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAWBees(on root: SCNNode) {
        if root.childNode(withName: "htJAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAWDew(on root: SCNNode) {
        if root.childNode(withName: "htJAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAWStone(on root: SCNNode) {
        if root.childNode(withName: "htJAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAWBase(on root: SCNNode) {
        if root.childNode(withName: "htJAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
