import SceneKit
import UIKit

/// Soft HT SoftGirthElasticMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthElasticMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVDBlooms(on: root)
        addHVDStems(on: root)
        addHVDLeaves(on: root)
        addHVDBees(on: root)
        addHVDDew(on: root)
        addHVDGrass(on: root)
        addHVDButterfly(on: root)
        addHVDStone(on: root)
        addHVDSoil(on: root)
        addHVDCloth(on: root)
        addHVDBase(on: root)
        addHVDShadow(on: root)
        polishSoftGirthElasticMossCrestMaterials(on: root)
    }

    private static func addHVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthElasticMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVDStems(on root: SCNNode) {
        if root.childNode(withName: "htHVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthElasticMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthElasticMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVDBees(on root: SCNNode) {
        if root.childNode(withName: "htHVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthElasticMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVDDew(on root: SCNNode) {
        if root.childNode(withName: "htHVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthElasticMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthElasticMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthElasticMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVDStone(on root: SCNNode) {
        if root.childNode(withName: "htHVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthElasticMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthElasticMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthElasticMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVDBase(on root: SCNNode) {
        if root.childNode(withName: "htHVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthElasticMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthElasticMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthElasticMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
