import SceneKit
import UIKit

/// Soft HT SoftSaddleGulletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleGulletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPMBlooms(on: root)
        addHPMStems(on: root)
        addHPMLeaves(on: root)
        addHPMBees(on: root)
        addHPMDew(on: root)
        addHPMGrass(on: root)
        addHPMButterfly(on: root)
        addHPMStone(on: root)
        addHPMSoil(on: root)
        addHPMCloth(on: root)
        addHPMBase(on: root)
        addHPMShadow(on: root)
        polishSoftSaddleGulletMossCrestMaterials(on: root)
    }

    private static func addHPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleGulletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPMStems(on root: SCNNode) {
        if root.childNode(withName: "htHPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleGulletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleGulletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPMBees(on root: SCNNode) {
        if root.childNode(withName: "htHPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleGulletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPMDew(on root: SCNNode) {
        if root.childNode(withName: "htHPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleGulletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleGulletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleGulletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPMStone(on root: SCNNode) {
        if root.childNode(withName: "htHPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleGulletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleGulletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleGulletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPMBase(on root: SCNNode) {
        if root.childNode(withName: "htHPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleGulletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleGulletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleGulletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
