import SceneKit
import UIKit

/// Soft HT SoftFleeceLinedRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFleeceLinedRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHOBlooms(on: root)
        addFHOStems(on: root)
        addFHOLeaves(on: root)
        addFHOBees(on: root)
        addFHODew(on: root)
        addFHOGrass(on: root)
        addFHOButterfly(on: root)
        addFHOStone(on: root)
        addFHOSoil(on: root)
        addFHOCloth(on: root)
        addFHOBase(on: root)
        addFHOShadow(on: root)
        polishSoftFleeceLinedRugMossCrestMaterials(on: root)
    }

    private static func addFHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFleeceLinedRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHOStems(on root: SCNNode) {
        if root.childNode(withName: "htFHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFleeceLinedRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFleeceLinedRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHOBees(on root: SCNNode) {
        if root.childNode(withName: "htFHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFleeceLinedRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHODew(on root: SCNNode) {
        if root.childNode(withName: "htFHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFleeceLinedRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFleeceLinedRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFleeceLinedRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHOStone(on root: SCNNode) {
        if root.childNode(withName: "htFHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFleeceLinedRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFleeceLinedRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFleeceLinedRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHOBase(on root: SCNNode) {
        if root.childNode(withName: "htFHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFleeceLinedRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFleeceLinedRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFleeceLinedRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
