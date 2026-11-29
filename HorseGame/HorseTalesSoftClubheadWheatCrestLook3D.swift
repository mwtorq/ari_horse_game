import SceneKit
import UIKit

/// Soft HT SoftClubheadWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClubheadWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHiiBlooms(on: root)
        addHiiStems(on: root)
        addHiiLeaves(on: root)
        addHiiBees(on: root)
        addHiiDew(on: root)
        addHiiGrass(on: root)
        addHiiButterfly(on: root)
        addHiiStone(on: root)
        addHiiSoil(on: root)
        addHiiCloth(on: root)
        addHiiBase(on: root)
        addHiiShadow(on: root)
        polishSoftClubheadWheatCrestMaterials(on: root)
    }

    private static func addHiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softClubheadWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiiStems(on root: SCNNode) {
        if root.childNode(withName: "htHiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softClubheadWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softClubheadWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHiiBees(on root: SCNNode) {
        if root.childNode(withName: "htHiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softClubheadWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiiDew(on root: SCNNode) {
        if root.childNode(withName: "htHiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softClubheadWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htHiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softClubheadWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softClubheadWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiiStone(on root: SCNNode) {
        if root.childNode(withName: "htHiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softClubheadWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htHiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubheadWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htHiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubheadWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiiBase(on root: SCNNode) {
        if root.childNode(withName: "htHiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubheadWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htHiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubheadWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClubheadWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
