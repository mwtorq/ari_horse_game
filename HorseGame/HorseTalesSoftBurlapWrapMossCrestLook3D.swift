import SceneKit
import UIKit

/// Soft HT SoftBurlapWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurlapWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPOBlooms(on: root)
        addDPOStems(on: root)
        addDPOLeaves(on: root)
        addDPOBees(on: root)
        addDPODew(on: root)
        addDPOGrass(on: root)
        addDPOButterfly(on: root)
        addDPOStone(on: root)
        addDPOSoil(on: root)
        addDPOCloth(on: root)
        addDPOBase(on: root)
        addDPOShadow(on: root)
        polishSoftBurlapWrapMossCrestMaterials(on: root)
    }

    private static func addDPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurlapWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPOStems(on root: SCNNode) {
        if root.childNode(withName: "htDPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurlapWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurlapWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPOBees(on root: SCNNode) {
        if root.childNode(withName: "htDPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurlapWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPODew(on root: SCNNode) {
        if root.childNode(withName: "htDPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurlapWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurlapWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurlapWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPOStone(on root: SCNNode) {
        if root.childNode(withName: "htDPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurlapWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurlapWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurlapWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPOBase(on root: SCNNode) {
        if root.childNode(withName: "htDPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurlapWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurlapWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurlapWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
