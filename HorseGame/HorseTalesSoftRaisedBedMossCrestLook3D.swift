import SceneKit
import UIKit

/// Soft HT SoftRaisedBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaisedBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPOBlooms(on: root)
        addAPOStems(on: root)
        addAPOLeaves(on: root)
        addAPOBees(on: root)
        addAPODew(on: root)
        addAPOGrass(on: root)
        addAPOButterfly(on: root)
        addAPOStone(on: root)
        addAPOSoil(on: root)
        addAPOCloth(on: root)
        addAPOBase(on: root)
        addAPOShadow(on: root)
        polishSoftRaisedBedMossCrestMaterials(on: root)
    }

    private static func addAPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaisedBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPOStems(on root: SCNNode) {
        if root.childNode(withName: "htAPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaisedBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaisedBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPOBees(on root: SCNNode) {
        if root.childNode(withName: "htAPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaisedBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPODew(on root: SCNNode) {
        if root.childNode(withName: "htAPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaisedBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaisedBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaisedBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPOStone(on root: SCNNode) {
        if root.childNode(withName: "htAPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaisedBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRaisedBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRaisedBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPOBase(on root: SCNNode) {
        if root.childNode(withName: "htAPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRaisedBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRaisedBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaisedBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
