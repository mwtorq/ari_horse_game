import SceneKit
import UIKit

/// Soft HT SoftPansyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPansyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZteBlooms(on: root)
        addZteStems(on: root)
        addZteLeaves(on: root)
        addZteBees(on: root)
        addZteDew(on: root)
        addZteGrass(on: root)
        addZteButterfly(on: root)
        addZteStone(on: root)
        addZteSoil(on: root)
        addZteCloth(on: root)
        addZteBase(on: root)
        addZteShadow(on: root)
        polishSoftPansyMossCrestMaterials(on: root)
    }

    private static func addZteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPansyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZteStems(on root: SCNNode) {
        if root.childNode(withName: "htZteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPansyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPansyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZteBees(on root: SCNNode) {
        if root.childNode(withName: "htZteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPansyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZteDew(on root: SCNNode) {
        if root.childNode(withName: "htZteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPansyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZteGrass(on root: SCNNode) {
        if root.childNode(withName: "htZteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPansyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPansyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZteStone(on root: SCNNode) {
        if root.childNode(withName: "htZteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPansyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZteSoil(on root: SCNNode) {
        if root.childNode(withName: "htZteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPansyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZteCloth(on root: SCNNode) {
        if root.childNode(withName: "htZteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPansyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZteBase(on root: SCNNode) {
        if root.childNode(withName: "htZteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPansyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZteShadow(on root: SCNNode) {
        if root.childNode(withName: "htZteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZteShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPansyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPansyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
