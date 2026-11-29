import SceneKit
import UIKit

/// Soft HT SoftBinShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBinShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYOBlooms(on: root)
        addCYOStems(on: root)
        addCYOLeaves(on: root)
        addCYOBees(on: root)
        addCYODew(on: root)
        addCYOGrass(on: root)
        addCYOButterfly(on: root)
        addCYOStone(on: root)
        addCYOSoil(on: root)
        addCYOCloth(on: root)
        addCYOBase(on: root)
        addCYOShadow(on: root)
        polishSoftBinShelfMossCrestMaterials(on: root)
    }

    private static func addCYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBinShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYOStems(on root: SCNNode) {
        if root.childNode(withName: "htCYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBinShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBinShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYOBees(on root: SCNNode) {
        if root.childNode(withName: "htCYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBinShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYODew(on root: SCNNode) {
        if root.childNode(withName: "htCYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBinShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBinShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBinShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYOStone(on root: SCNNode) {
        if root.childNode(withName: "htCYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBinShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBinShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBinShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYOBase(on root: SCNNode) {
        if root.childNode(withName: "htCYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBinShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBinShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBinShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
