import SceneKit
import UIKit

/// Soft HT SoftCandleLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCandleLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCavBlooms(on: root)
        addCavStems(on: root)
        addCavLeaves(on: root)
        addCavBees(on: root)
        addCavDew(on: root)
        addCavGrass(on: root)
        addCavButterfly(on: root)
        addCavStone(on: root)
        addCavSoil(on: root)
        addCavCloth(on: root)
        addCavBase(on: root)
        addCavShadow(on: root)
        polishSoftCandleLichenCrestMaterials(on: root)
    }

    private static func addCavBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCavBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCandleLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCavStems(on root: SCNNode) {
        if root.childNode(withName: "htCavStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCandleLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCavLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCavLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCandleLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCavBees(on root: SCNNode) {
        if root.childNode(withName: "htCavBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCandleLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCavDew(on root: SCNNode) {
        if root.childNode(withName: "htCavDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCandleLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCavGrass(on root: SCNNode) {
        if root.childNode(withName: "htCavGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCandleLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCavButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCavButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCandleLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCavStone(on root: SCNNode) {
        if root.childNode(withName: "htCavStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCandleLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCavSoil(on root: SCNNode) {
        if root.childNode(withName: "htCavSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCandleLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCavCloth(on root: SCNNode) {
        if root.childNode(withName: "htCavCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCandleLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCavBase(on root: SCNNode) {
        if root.childNode(withName: "htCavBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCandleLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCavShadow(on root: SCNNode) {
        if root.childNode(withName: "htCavShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCavShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCandleLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCandleLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
