import SceneKit
import UIKit

/// Soft HT SoftCarpetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarpetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCauBlooms(on: root)
        addCauStems(on: root)
        addCauLeaves(on: root)
        addCauBees(on: root)
        addCauDew(on: root)
        addCauGrass(on: root)
        addCauButterfly(on: root)
        addCauStone(on: root)
        addCauSoil(on: root)
        addCauCloth(on: root)
        addCauBase(on: root)
        addCauShadow(on: root)
        polishSoftCarpetMossCrestMaterials(on: root)
    }

    private static func addCauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarpetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCauStems(on root: SCNNode) {
        if root.childNode(withName: "htCauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarpetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarpetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCauBees(on root: SCNNode) {
        if root.childNode(withName: "htCauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarpetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCauDew(on root: SCNNode) {
        if root.childNode(withName: "htCauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarpetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCauGrass(on root: SCNNode) {
        if root.childNode(withName: "htCauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarpetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarpetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCauStone(on root: SCNNode) {
        if root.childNode(withName: "htCauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarpetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCauSoil(on root: SCNNode) {
        if root.childNode(withName: "htCauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarpetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCauCloth(on root: SCNNode) {
        if root.childNode(withName: "htCauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarpetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCauBase(on root: SCNNode) {
        if root.childNode(withName: "htCauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarpetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCauShadow(on root: SCNNode) {
        if root.childNode(withName: "htCauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCauShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarpetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarpetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
