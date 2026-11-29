import SceneKit
import UIKit

/// Soft HT SoftWineRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWineRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVUBlooms(on: root)
        addDVUStems(on: root)
        addDVULeaves(on: root)
        addDVUBees(on: root)
        addDVUDew(on: root)
        addDVUGrass(on: root)
        addDVUButterfly(on: root)
        addDVUStone(on: root)
        addDVUSoil(on: root)
        addDVUCloth(on: root)
        addDVUBase(on: root)
        addDVUShadow(on: root)
        polishSoftWineRackMossCrestMaterials(on: root)
    }

    private static func addDVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWineRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVUStems(on root: SCNNode) {
        if root.childNode(withName: "htDVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWineRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWineRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVUBees(on root: SCNNode) {
        if root.childNode(withName: "htDVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWineRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVUDew(on root: SCNNode) {
        if root.childNode(withName: "htDVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWineRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWineRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWineRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVUStone(on root: SCNNode) {
        if root.childNode(withName: "htDVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWineRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWineRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWineRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVUBase(on root: SCNNode) {
        if root.childNode(withName: "htDVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWineRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWineRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWineRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
