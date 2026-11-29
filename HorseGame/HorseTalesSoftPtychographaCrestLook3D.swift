import SceneKit
import UIKit

/// Soft HT SoftPtychographaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPtychographaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addImiBlooms(on: root)
        addImiStems(on: root)
        addImiLeaves(on: root)
        addImiBees(on: root)
        addImiDew(on: root)
        addImiGrass(on: root)
        addImiButterfly(on: root)
        addImiStone(on: root)
        addImiSoil(on: root)
        addImiCloth(on: root)
        addImiBase(on: root)
        addImiShadow(on: root)
        polishSoftPtychographaCrestMaterials(on: root)
    }

    private static func addImiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htImiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPtychographaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImiStems(on root: SCNNode) {
        if root.childNode(withName: "htImiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPtychographaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htImiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPtychographaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addImiBees(on root: SCNNode) {
        if root.childNode(withName: "htImiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPtychographaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImiDew(on root: SCNNode) {
        if root.childNode(withName: "htImiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPtychographaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addImiGrass(on root: SCNNode) {
        if root.childNode(withName: "htImiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPtychographaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addImiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htImiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPtychographaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImiStone(on root: SCNNode) {
        if root.childNode(withName: "htImiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPtychographaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImiSoil(on root: SCNNode) {
        if root.childNode(withName: "htImiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtychographaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImiCloth(on root: SCNNode) {
        if root.childNode(withName: "htImiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtychographaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImiBase(on root: SCNNode) {
        if root.childNode(withName: "htImiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtychographaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImiShadow(on root: SCNNode) {
        if root.childNode(withName: "htImiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtychographaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPtychographaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
