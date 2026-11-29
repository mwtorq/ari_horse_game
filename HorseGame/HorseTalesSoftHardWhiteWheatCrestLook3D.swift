import SceneKit
import UIKit

/// Soft HT SoftHardWhiteWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardWhiteWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFiiBlooms(on: root)
        addFiiStems(on: root)
        addFiiLeaves(on: root)
        addFiiBees(on: root)
        addFiiDew(on: root)
        addFiiGrass(on: root)
        addFiiButterfly(on: root)
        addFiiStone(on: root)
        addFiiSoil(on: root)
        addFiiCloth(on: root)
        addFiiBase(on: root)
        addFiiShadow(on: root)
        polishSoftHardWhiteWheatCrestMaterials(on: root)
    }

    private static func addFiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardWhiteWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiiStems(on root: SCNNode) {
        if root.childNode(withName: "htFiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardWhiteWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardWhiteWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFiiBees(on root: SCNNode) {
        if root.childNode(withName: "htFiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardWhiteWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiiDew(on root: SCNNode) {
        if root.childNode(withName: "htFiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardWhiteWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardWhiteWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardWhiteWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiiStone(on root: SCNNode) {
        if root.childNode(withName: "htFiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardWhiteWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardWhiteWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardWhiteWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiiBase(on root: SCNNode) {
        if root.childNode(withName: "htFiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardWhiteWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardWhiteWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardWhiteWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
