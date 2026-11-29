import SceneKit
import UIKit

/// Soft HT SoftCreekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXbiBlooms(on: root)
        addXbiStems(on: root)
        addXbiLeaves(on: root)
        addXbiBees(on: root)
        addXbiDew(on: root)
        addXbiGrass(on: root)
        addXbiButterfly(on: root)
        addXbiStone(on: root)
        addXbiSoil(on: root)
        addXbiCloth(on: root)
        addXbiBase(on: root)
        addXbiShadow(on: root)
        polishSoftCreekMossCrestMaterials(on: root)
    }

    private static func addXbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbiStems(on root: SCNNode) {
        if root.childNode(withName: "htXbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXbiBees(on root: SCNNode) {
        if root.childNode(withName: "htXbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbiDew(on root: SCNNode) {
        if root.childNode(withName: "htXbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbiStone(on root: SCNNode) {
        if root.childNode(withName: "htXbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbiBase(on root: SCNNode) {
        if root.childNode(withName: "htXbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
