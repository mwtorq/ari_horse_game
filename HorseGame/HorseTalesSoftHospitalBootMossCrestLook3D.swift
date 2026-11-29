import SceneKit
import UIKit

/// Soft HT SoftHospitalBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHospitalBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHZBlooms(on: root)
        addCHZStems(on: root)
        addCHZLeaves(on: root)
        addCHZBees(on: root)
        addCHZDew(on: root)
        addCHZGrass(on: root)
        addCHZButterfly(on: root)
        addCHZStone(on: root)
        addCHZSoil(on: root)
        addCHZCloth(on: root)
        addCHZBase(on: root)
        addCHZShadow(on: root)
        polishSoftHospitalBootMossCrestMaterials(on: root)
    }

    private static func addCHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHospitalBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHZStems(on root: SCNNode) {
        if root.childNode(withName: "htCHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHospitalBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHospitalBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHZBees(on root: SCNNode) {
        if root.childNode(withName: "htCHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHospitalBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHZDew(on root: SCNNode) {
        if root.childNode(withName: "htCHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHospitalBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHospitalBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHospitalBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHZStone(on root: SCNNode) {
        if root.childNode(withName: "htCHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHospitalBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHospitalBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHospitalBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHZBase(on root: SCNNode) {
        if root.childNode(withName: "htCHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHospitalBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHospitalBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHospitalBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
