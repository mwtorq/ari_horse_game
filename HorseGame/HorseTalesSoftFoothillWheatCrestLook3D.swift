import SceneKit
import UIKit

/// Soft HT SoftFoothillWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoothillWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFhwBlooms(on: root)
        addFhwStems(on: root)
        addFhwLeaves(on: root)
        addFhwBees(on: root)
        addFhwDew(on: root)
        addFhwGrass(on: root)
        addFhwButterfly(on: root)
        addFhwStone(on: root)
        addFhwSoil(on: root)
        addFhwCloth(on: root)
        addFhwBase(on: root)
        addFhwShadow(on: root)
        polishSoftFoothillWheatCrestMaterials(on: root)
    }

    private static func addFhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoothillWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhwStems(on root: SCNNode) {
        if root.childNode(withName: "htFhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoothillWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoothillWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFhwBees(on root: SCNNode) {
        if root.childNode(withName: "htFhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoothillWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhwDew(on root: SCNNode) {
        if root.childNode(withName: "htFhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoothillWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htFhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoothillWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoothillWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhwStone(on root: SCNNode) {
        if root.childNode(withName: "htFhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoothillWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htFhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoothillWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htFhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoothillWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhwBase(on root: SCNNode) {
        if root.childNode(withName: "htFhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoothillWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htFhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoothillWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoothillWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
