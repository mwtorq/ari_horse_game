import SceneKit
import UIKit

/// Soft HT SoftMartingaleIrishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleIrishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXOBlooms(on: root)
        addHXOStems(on: root)
        addHXOLeaves(on: root)
        addHXOBees(on: root)
        addHXODew(on: root)
        addHXOGrass(on: root)
        addHXOButterfly(on: root)
        addHXOStone(on: root)
        addHXOSoil(on: root)
        addHXOCloth(on: root)
        addHXOBase(on: root)
        addHXOShadow(on: root)
        polishSoftMartingaleIrishMossCrestMaterials(on: root)
    }

    private static func addHXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleIrishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXOStems(on root: SCNNode) {
        if root.childNode(withName: "htHXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleIrishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleIrishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXOBees(on root: SCNNode) {
        if root.childNode(withName: "htHXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleIrishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXODew(on root: SCNNode) {
        if root.childNode(withName: "htHXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleIrishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleIrishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleIrishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXOStone(on root: SCNNode) {
        if root.childNode(withName: "htHXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleIrishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleIrishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleIrishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXOBase(on root: SCNNode) {
        if root.childNode(withName: "htHXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleIrishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleIrishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleIrishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
