import SceneKit
import UIKit

/// Soft HT SoftBacillusThurMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBacillusThurMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRBBlooms(on: root)
        addDRBStems(on: root)
        addDRBLeaves(on: root)
        addDRBBees(on: root)
        addDRBDew(on: root)
        addDRBGrass(on: root)
        addDRBButterfly(on: root)
        addDRBStone(on: root)
        addDRBSoil(on: root)
        addDRBCloth(on: root)
        addDRBBase(on: root)
        addDRBShadow(on: root)
        polishSoftBacillusThurMossCrestMaterials(on: root)
    }

    private static func addDRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBacillusThurMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRBStems(on root: SCNNode) {
        if root.childNode(withName: "htDRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBacillusThurMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBacillusThurMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRBBees(on root: SCNNode) {
        if root.childNode(withName: "htDRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBacillusThurMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRBDew(on root: SCNNode) {
        if root.childNode(withName: "htDRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBacillusThurMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBacillusThurMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBacillusThurMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRBStone(on root: SCNNode) {
        if root.childNode(withName: "htDRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBacillusThurMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBacillusThurMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBacillusThurMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRBBase(on root: SCNNode) {
        if root.childNode(withName: "htDRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBacillusThurMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBacillusThurMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBacillusThurMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
