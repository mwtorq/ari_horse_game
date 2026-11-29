import SceneKit
import UIKit

/// Soft HT SoftPartsWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPartsWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTOBlooms(on: root)
        addCTOStems(on: root)
        addCTOLeaves(on: root)
        addCTOBees(on: root)
        addCTODew(on: root)
        addCTOGrass(on: root)
        addCTOButterfly(on: root)
        addCTOStone(on: root)
        addCTOSoil(on: root)
        addCTOCloth(on: root)
        addCTOBase(on: root)
        addCTOShadow(on: root)
        polishSoftPartsWasherMossCrestMaterials(on: root)
    }

    private static func addCTOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPartsWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTOStems(on root: SCNNode) {
        if root.childNode(withName: "htCTOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPartsWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPartsWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTOBees(on root: SCNNode) {
        if root.childNode(withName: "htCTOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPartsWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTODew(on root: SCNNode) {
        if root.childNode(withName: "htCTODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPartsWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPartsWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPartsWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTOStone(on root: SCNNode) {
        if root.childNode(withName: "htCTOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPartsWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPartsWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPartsWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTOBase(on root: SCNNode) {
        if root.childNode(withName: "htCTOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPartsWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPartsWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPartsWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
