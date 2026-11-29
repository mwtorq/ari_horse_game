import SceneKit
import UIKit

/// Soft HT SoftSantaFeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSantaFeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSffBlooms(on: root)
        addSffStems(on: root)
        addSffLeaves(on: root)
        addSffBees(on: root)
        addSffDew(on: root)
        addSffGrass(on: root)
        addSffButterfly(on: root)
        addSffStone(on: root)
        addSffSoil(on: root)
        addSffCloth(on: root)
        addSffBase(on: root)
        addSffShadow(on: root)
        polishSoftSantaFeCrestMaterials(on: root)
    }

    private static func addSffBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSffBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSantaFeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSffStems(on root: SCNNode) {
        if root.childNode(withName: "htSffStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSantaFeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSffLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSffLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSantaFeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSffBees(on root: SCNNode) {
        if root.childNode(withName: "htSffBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSantaFeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSffDew(on root: SCNNode) {
        if root.childNode(withName: "htSffDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSantaFeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSffGrass(on root: SCNNode) {
        if root.childNode(withName: "htSffGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSantaFeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSffButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSffButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSantaFeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSffStone(on root: SCNNode) {
        if root.childNode(withName: "htSffStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSantaFeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSffSoil(on root: SCNNode) {
        if root.childNode(withName: "htSffSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSantaFeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSffCloth(on root: SCNNode) {
        if root.childNode(withName: "htSffCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSantaFeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSffBase(on root: SCNNode) {
        if root.childNode(withName: "htSffBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSantaFeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSffShadow(on root: SCNNode) {
        if root.childNode(withName: "htSffShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSffShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSantaFeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSantaFeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
