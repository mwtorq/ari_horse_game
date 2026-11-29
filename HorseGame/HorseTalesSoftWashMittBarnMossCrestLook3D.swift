import SceneKit
import UIKit

/// Soft HT SoftWashMittBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashMittBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRUBlooms(on: root)
        addFRUStems(on: root)
        addFRULeaves(on: root)
        addFRUBees(on: root)
        addFRUDew(on: root)
        addFRUGrass(on: root)
        addFRUButterfly(on: root)
        addFRUStone(on: root)
        addFRUSoil(on: root)
        addFRUCloth(on: root)
        addFRUBase(on: root)
        addFRUShadow(on: root)
        polishSoftWashMittBarnMossCrestMaterials(on: root)
    }

    private static func addFRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashMittBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRUStems(on root: SCNNode) {
        if root.childNode(withName: "htFRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashMittBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashMittBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRUBees(on root: SCNNode) {
        if root.childNode(withName: "htFRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashMittBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRUDew(on root: SCNNode) {
        if root.childNode(withName: "htFRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashMittBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashMittBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashMittBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRUStone(on root: SCNNode) {
        if root.childNode(withName: "htFRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashMittBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashMittBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashMittBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRUBase(on root: SCNNode) {
        if root.childNode(withName: "htFRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashMittBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashMittBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashMittBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
