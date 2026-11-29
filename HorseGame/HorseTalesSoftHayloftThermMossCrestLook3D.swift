import SceneKit
import UIKit

/// Soft HT SoftHayloftThermMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftThermMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTOBlooms(on: root)
        addGTOStems(on: root)
        addGTOLeaves(on: root)
        addGTOBees(on: root)
        addGTODew(on: root)
        addGTOGrass(on: root)
        addGTOButterfly(on: root)
        addGTOStone(on: root)
        addGTOSoil(on: root)
        addGTOCloth(on: root)
        addGTOBase(on: root)
        addGTOShadow(on: root)
        polishSoftHayloftThermMossCrestMaterials(on: root)
    }

    private static func addGTOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftThermMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTOStems(on root: SCNNode) {
        if root.childNode(withName: "htGTOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftThermMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftThermMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTOBees(on root: SCNNode) {
        if root.childNode(withName: "htGTOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftThermMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTODew(on root: SCNNode) {
        if root.childNode(withName: "htGTODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftThermMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftThermMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftThermMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTOStone(on root: SCNNode) {
        if root.childNode(withName: "htGTOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftThermMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftThermMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftThermMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTOBase(on root: SCNNode) {
        if root.childNode(withName: "htGTOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftThermMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayloftThermMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftThermMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
