import SceneKit
import UIKit

/// Soft HT SoftBunodophoronCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBunodophoronCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYmiBlooms(on: root)
        addYmiStems(on: root)
        addYmiLeaves(on: root)
        addYmiBees(on: root)
        addYmiDew(on: root)
        addYmiGrass(on: root)
        addYmiButterfly(on: root)
        addYmiStone(on: root)
        addYmiSoil(on: root)
        addYmiCloth(on: root)
        addYmiBase(on: root)
        addYmiShadow(on: root)
        polishSoftBunodophoronCrestMaterials(on: root)
    }

    private static func addYmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBunodophoronCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmiStems(on root: SCNNode) {
        if root.childNode(withName: "htYmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBunodophoronCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBunodophoronCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYmiBees(on root: SCNNode) {
        if root.childNode(withName: "htYmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBunodophoronCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmiDew(on root: SCNNode) {
        if root.childNode(withName: "htYmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBunodophoronCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBunodophoronCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBunodophoronCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmiStone(on root: SCNNode) {
        if root.childNode(withName: "htYmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBunodophoronCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBunodophoronCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBunodophoronCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmiBase(on root: SCNNode) {
        if root.childNode(withName: "htYmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBunodophoronCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBunodophoronCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBunodophoronCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
