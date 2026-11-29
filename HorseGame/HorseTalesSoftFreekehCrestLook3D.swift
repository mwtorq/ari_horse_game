import SceneKit
import UIKit

/// Soft HT SoftFreekehCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFreekehCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFrlBlooms(on: root)
        addFrlStems(on: root)
        addFrlLeaves(on: root)
        addFrlBees(on: root)
        addFrlDew(on: root)
        addFrlGrass(on: root)
        addFrlButterfly(on: root)
        addFrlStone(on: root)
        addFrlSoil(on: root)
        addFrlCloth(on: root)
        addFrlBase(on: root)
        addFrlShadow(on: root)
        polishSoftFreekehCrestMaterials(on: root)
    }

    private static func addFrlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFrlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFreekehCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrlStems(on root: SCNNode) {
        if root.childNode(withName: "htFrlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFreekehCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFrlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFreekehCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFrlBees(on root: SCNNode) {
        if root.childNode(withName: "htFrlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFreekehCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrlDew(on root: SCNNode) {
        if root.childNode(withName: "htFrlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFreekehCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFrlGrass(on root: SCNNode) {
        if root.childNode(withName: "htFrlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFreekehCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFrlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFrlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFreekehCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrlStone(on root: SCNNode) {
        if root.childNode(withName: "htFrlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFreekehCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrlSoil(on root: SCNNode) {
        if root.childNode(withName: "htFrlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFreekehCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrlCloth(on root: SCNNode) {
        if root.childNode(withName: "htFrlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFreekehCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrlBase(on root: SCNNode) {
        if root.childNode(withName: "htFrlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFreekehCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrlShadow(on root: SCNNode) {
        if root.childNode(withName: "htFrlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrlShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFreekehCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFreekehCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
