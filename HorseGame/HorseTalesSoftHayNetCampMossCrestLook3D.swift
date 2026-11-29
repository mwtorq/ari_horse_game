import SceneKit
import UIKit

/// Soft HT SoftHayNetCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayNetCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVQBlooms(on: root)
        addFVQStems(on: root)
        addFVQLeaves(on: root)
        addFVQBees(on: root)
        addFVQDew(on: root)
        addFVQGrass(on: root)
        addFVQButterfly(on: root)
        addFVQStone(on: root)
        addFVQSoil(on: root)
        addFVQCloth(on: root)
        addFVQBase(on: root)
        addFVQShadow(on: root)
        polishSoftHayNetCampMossCrestMaterials(on: root)
    }

    private static func addFVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayNetCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVQStems(on root: SCNNode) {
        if root.childNode(withName: "htFVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayNetCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayNetCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVQBees(on root: SCNNode) {
        if root.childNode(withName: "htFVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayNetCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVQDew(on root: SCNNode) {
        if root.childNode(withName: "htFVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayNetCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayNetCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayNetCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVQStone(on root: SCNNode) {
        if root.childNode(withName: "htFVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayNetCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayNetCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayNetCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVQBase(on root: SCNNode) {
        if root.childNode(withName: "htFVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayNetCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayNetCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayNetCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
