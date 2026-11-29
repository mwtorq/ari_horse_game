import SceneKit
import UIKit

/// Soft HT SoftYuccaHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYuccaHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEQBlooms(on: root)
        addFEQStems(on: root)
        addFEQLeaves(on: root)
        addFEQBees(on: root)
        addFEQDew(on: root)
        addFEQGrass(on: root)
        addFEQButterfly(on: root)
        addFEQStone(on: root)
        addFEQSoil(on: root)
        addFEQCloth(on: root)
        addFEQBase(on: root)
        addFEQShadow(on: root)
        polishSoftYuccaHoofMossCrestMaterials(on: root)
    }

    private static func addFEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softYuccaHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEQStems(on root: SCNNode) {
        if root.childNode(withName: "htFEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softYuccaHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softYuccaHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEQBees(on root: SCNNode) {
        if root.childNode(withName: "htFEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softYuccaHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEQDew(on root: SCNNode) {
        if root.childNode(withName: "htFEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softYuccaHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softYuccaHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softYuccaHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEQStone(on root: SCNNode) {
        if root.childNode(withName: "htFEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softYuccaHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuccaHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuccaHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEQBase(on root: SCNNode) {
        if root.childNode(withName: "htFEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuccaHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuccaHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYuccaHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
