import SceneKit
import UIKit

/// Soft HT SoftBlackOatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackOatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXiiBlooms(on: root)
        addXiiStems(on: root)
        addXiiLeaves(on: root)
        addXiiBees(on: root)
        addXiiDew(on: root)
        addXiiGrass(on: root)
        addXiiButterfly(on: root)
        addXiiStone(on: root)
        addXiiSoil(on: root)
        addXiiCloth(on: root)
        addXiiBase(on: root)
        addXiiShadow(on: root)
        polishSoftBlackOatCrestMaterials(on: root)
    }

    private static func addXiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackOatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiiStems(on root: SCNNode) {
        if root.childNode(withName: "htXiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackOatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackOatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXiiBees(on root: SCNNode) {
        if root.childNode(withName: "htXiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackOatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiiDew(on root: SCNNode) {
        if root.childNode(withName: "htXiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackOatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackOatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackOatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiiStone(on root: SCNNode) {
        if root.childNode(withName: "htXiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackOatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackOatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackOatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiiBase(on root: SCNNode) {
        if root.childNode(withName: "htXiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackOatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackOatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackOatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
