import SceneKit
import UIKit

/// Soft HT SoftRedOatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedOatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYiiBlooms(on: root)
        addYiiStems(on: root)
        addYiiLeaves(on: root)
        addYiiBees(on: root)
        addYiiDew(on: root)
        addYiiGrass(on: root)
        addYiiButterfly(on: root)
        addYiiStone(on: root)
        addYiiSoil(on: root)
        addYiiCloth(on: root)
        addYiiBase(on: root)
        addYiiShadow(on: root)
        polishSoftRedOatCrestMaterials(on: root)
    }

    private static func addYiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedOatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiiStems(on root: SCNNode) {
        if root.childNode(withName: "htYiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedOatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedOatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYiiBees(on root: SCNNode) {
        if root.childNode(withName: "htYiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedOatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiiDew(on root: SCNNode) {
        if root.childNode(withName: "htYiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedOatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedOatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedOatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiiStone(on root: SCNNode) {
        if root.childNode(withName: "htYiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedOatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedOatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedOatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiiBase(on root: SCNNode) {
        if root.childNode(withName: "htYiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedOatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedOatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedOatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
