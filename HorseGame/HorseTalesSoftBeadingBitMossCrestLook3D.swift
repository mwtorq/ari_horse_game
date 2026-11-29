import SceneKit
import UIKit

/// Soft HT SoftBeadingBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeadingBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDERBlooms(on: root)
        addDERStems(on: root)
        addDERLeaves(on: root)
        addDERBees(on: root)
        addDERDew(on: root)
        addDERGrass(on: root)
        addDERButterfly(on: root)
        addDERStone(on: root)
        addDERSoil(on: root)
        addDERCloth(on: root)
        addDERBase(on: root)
        addDERShadow(on: root)
        polishSoftBeadingBitMossCrestMaterials(on: root)
    }

    private static func addDERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeadingBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDERStems(on root: SCNNode) {
        if root.childNode(withName: "htDERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeadingBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeadingBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDERBees(on root: SCNNode) {
        if root.childNode(withName: "htDERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeadingBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDERDew(on root: SCNNode) {
        if root.childNode(withName: "htDERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeadingBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDERGrass(on root: SCNNode) {
        if root.childNode(withName: "htDERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeadingBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeadingBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDERStone(on root: SCNNode) {
        if root.childNode(withName: "htDERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeadingBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDERSoil(on root: SCNNode) {
        if root.childNode(withName: "htDERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadingBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDERCloth(on root: SCNNode) {
        if root.childNode(withName: "htDERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadingBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDERBase(on root: SCNNode) {
        if root.childNode(withName: "htDERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadingBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDERShadow(on root: SCNNode) {
        if root.childNode(withName: "htDERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDERShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadingBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeadingBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
