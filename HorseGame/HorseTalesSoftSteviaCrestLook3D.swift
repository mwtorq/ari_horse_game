import SceneKit
import UIKit

/// Soft HT SoftSteviaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteviaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStwBlooms(on: root)
        addStwStems(on: root)
        addStwLeaves(on: root)
        addStwBees(on: root)
        addStwDew(on: root)
        addStwGrass(on: root)
        addStwButterfly(on: root)
        addStwStone(on: root)
        addStwSoil(on: root)
        addStwCloth(on: root)
        addStwBase(on: root)
        addStwShadow(on: root)
        polishSoftSteviaCrestMaterials(on: root)
    }

    private static func addStwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteviaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStwStems(on root: SCNNode) {
        if root.childNode(withName: "htStwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteviaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteviaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStwBees(on root: SCNNode) {
        if root.childNode(withName: "htStwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteviaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStwDew(on root: SCNNode) {
        if root.childNode(withName: "htStwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteviaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStwGrass(on root: SCNNode) {
        if root.childNode(withName: "htStwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteviaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteviaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStwStone(on root: SCNNode) {
        if root.childNode(withName: "htStwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteviaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStwSoil(on root: SCNNode) {
        if root.childNode(withName: "htStwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteviaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStwCloth(on root: SCNNode) {
        if root.childNode(withName: "htStwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteviaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStwBase(on root: SCNNode) {
        if root.childNode(withName: "htStwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteviaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStwShadow(on root: SCNNode) {
        if root.childNode(withName: "htStwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteviaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteviaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
