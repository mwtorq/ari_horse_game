import SceneKit
import UIKit

/// Soft HT SoftRosetteShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRXBlooms(on: root)
        addIRXStems(on: root)
        addIRXLeaves(on: root)
        addIRXBees(on: root)
        addIRXDew(on: root)
        addIRXGrass(on: root)
        addIRXButterfly(on: root)
        addIRXStone(on: root)
        addIRXSoil(on: root)
        addIRXCloth(on: root)
        addIRXBase(on: root)
        addIRXShadow(on: root)
        polishSoftRosetteShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRXStems(on root: SCNNode) {
        if root.childNode(withName: "htIRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRXBees(on root: SCNNode) {
        if root.childNode(withName: "htIRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRXDew(on root: SCNNode) {
        if root.childNode(withName: "htIRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRXStone(on root: SCNNode) {
        if root.childNode(withName: "htIRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRXBase(on root: SCNNode) {
        if root.childNode(withName: "htIRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
