import SceneKit
import UIKit

/// Soft HT SoftKingBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKboBlooms(on: root)
        addKboStems(on: root)
        addKboLeaves(on: root)
        addKboBees(on: root)
        addKboDew(on: root)
        addKboGrass(on: root)
        addKboButterfly(on: root)
        addKboStone(on: root)
        addKboSoil(on: root)
        addKboCloth(on: root)
        addKboBase(on: root)
        addKboShadow(on: root)
        polishSoftKingBoleteCrestMaterials(on: root)
    }

    private static func addKboBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKboBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKboStems(on root: SCNNode) {
        if root.childNode(withName: "htKboStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKboLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKboLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKboBees(on root: SCNNode) {
        if root.childNode(withName: "htKboBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKboDew(on root: SCNNode) {
        if root.childNode(withName: "htKboDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKboGrass(on root: SCNNode) {
        if root.childNode(withName: "htKboGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKboButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKboButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKboStone(on root: SCNNode) {
        if root.childNode(withName: "htKboStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKboSoil(on root: SCNNode) {
        if root.childNode(withName: "htKboSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKingBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKboCloth(on root: SCNNode) {
        if root.childNode(withName: "htKboCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKingBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKboBase(on root: SCNNode) {
        if root.childNode(withName: "htKboBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKingBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKboShadow(on root: SCNNode) {
        if root.childNode(withName: "htKboShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKboShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKingBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
