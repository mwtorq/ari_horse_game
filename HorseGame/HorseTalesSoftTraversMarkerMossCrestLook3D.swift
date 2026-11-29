import SceneKit
import UIKit

/// Soft HT SoftTraversMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTraversMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOZBlooms(on: root)
        addFOZStems(on: root)
        addFOZLeaves(on: root)
        addFOZBees(on: root)
        addFOZDew(on: root)
        addFOZGrass(on: root)
        addFOZButterfly(on: root)
        addFOZStone(on: root)
        addFOZSoil(on: root)
        addFOZCloth(on: root)
        addFOZBase(on: root)
        addFOZShadow(on: root)
        polishSoftTraversMarkerMossCrestMaterials(on: root)
    }

    private static func addFOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTraversMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOZStems(on root: SCNNode) {
        if root.childNode(withName: "htFOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTraversMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTraversMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOZBees(on root: SCNNode) {
        if root.childNode(withName: "htFOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTraversMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOZDew(on root: SCNNode) {
        if root.childNode(withName: "htFOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTraversMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTraversMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTraversMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOZStone(on root: SCNNode) {
        if root.childNode(withName: "htFOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTraversMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraversMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraversMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOZBase(on root: SCNNode) {
        if root.childNode(withName: "htFOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraversMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraversMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTraversMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
