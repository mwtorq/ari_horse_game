import SceneKit
import UIKit

/// Soft HT SoftPolishWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolishWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBiiBlooms(on: root)
        addBiiStems(on: root)
        addBiiLeaves(on: root)
        addBiiBees(on: root)
        addBiiDew(on: root)
        addBiiGrass(on: root)
        addBiiButterfly(on: root)
        addBiiStone(on: root)
        addBiiSoil(on: root)
        addBiiCloth(on: root)
        addBiiBase(on: root)
        addBiiShadow(on: root)
        polishSoftPolishWheatCrestMaterials(on: root)
    }

    private static func addBiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolishWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBiiStems(on root: SCNNode) {
        if root.childNode(withName: "htBiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolishWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolishWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBiiBees(on root: SCNNode) {
        if root.childNode(withName: "htBiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolishWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBiiDew(on root: SCNNode) {
        if root.childNode(withName: "htBiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolishWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolishWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolishWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBiiStone(on root: SCNNode) {
        if root.childNode(withName: "htBiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolishWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPolishWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPolishWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBiiBase(on root: SCNNode) {
        if root.childNode(withName: "htBiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPolishWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPolishWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolishWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
