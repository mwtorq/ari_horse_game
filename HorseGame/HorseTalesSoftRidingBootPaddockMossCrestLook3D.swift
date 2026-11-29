import SceneKit
import UIKit

/// Soft HT SoftRidingBootPaddockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidingBootPaddockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKPBlooms(on: root)
        addFKPStems(on: root)
        addFKPLeaves(on: root)
        addFKPBees(on: root)
        addFKPDew(on: root)
        addFKPGrass(on: root)
        addFKPButterfly(on: root)
        addFKPStone(on: root)
        addFKPSoil(on: root)
        addFKPCloth(on: root)
        addFKPBase(on: root)
        addFKPShadow(on: root)
        polishSoftRidingBootPaddockMossCrestMaterials(on: root)
    }

    private static func addFKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidingBootPaddockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKPStems(on root: SCNNode) {
        if root.childNode(withName: "htFKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidingBootPaddockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidingBootPaddockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKPBees(on root: SCNNode) {
        if root.childNode(withName: "htFKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidingBootPaddockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKPDew(on root: SCNNode) {
        if root.childNode(withName: "htFKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidingBootPaddockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidingBootPaddockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidingBootPaddockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKPStone(on root: SCNNode) {
        if root.childNode(withName: "htFKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidingBootPaddockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingBootPaddockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingBootPaddockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKPBase(on root: SCNNode) {
        if root.childNode(withName: "htFKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingBootPaddockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingBootPaddockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidingBootPaddockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
