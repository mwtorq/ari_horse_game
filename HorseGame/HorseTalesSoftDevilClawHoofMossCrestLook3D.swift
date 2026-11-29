import SceneKit
import UIKit

/// Soft HT SoftDevilClawHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDevilClawHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFERBlooms(on: root)
        addFERStems(on: root)
        addFERLeaves(on: root)
        addFERBees(on: root)
        addFERDew(on: root)
        addFERGrass(on: root)
        addFERButterfly(on: root)
        addFERStone(on: root)
        addFERSoil(on: root)
        addFERCloth(on: root)
        addFERBase(on: root)
        addFERShadow(on: root)
        polishSoftDevilClawHoofMossCrestMaterials(on: root)
    }

    private static func addFERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDevilClawHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFERStems(on root: SCNNode) {
        if root.childNode(withName: "htFERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDevilClawHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDevilClawHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFERBees(on root: SCNNode) {
        if root.childNode(withName: "htFERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDevilClawHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFERDew(on root: SCNNode) {
        if root.childNode(withName: "htFERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDevilClawHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFERGrass(on root: SCNNode) {
        if root.childNode(withName: "htFERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDevilClawHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDevilClawHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFERStone(on root: SCNNode) {
        if root.childNode(withName: "htFERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDevilClawHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFERSoil(on root: SCNNode) {
        if root.childNode(withName: "htFERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilClawHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFERCloth(on root: SCNNode) {
        if root.childNode(withName: "htFERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilClawHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFERBase(on root: SCNNode) {
        if root.childNode(withName: "htFERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilClawHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFERShadow(on root: SCNNode) {
        if root.childNode(withName: "htFERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFERShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDevilClawHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDevilClawHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
