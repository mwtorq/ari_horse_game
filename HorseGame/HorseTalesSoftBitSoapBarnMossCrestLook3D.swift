import SceneKit
import UIKit

/// Soft HT SoftBitSoapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitSoapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZOBlooms(on: root)
        addHZOStems(on: root)
        addHZOLeaves(on: root)
        addHZOBees(on: root)
        addHZODew(on: root)
        addHZOGrass(on: root)
        addHZOButterfly(on: root)
        addHZOStone(on: root)
        addHZOSoil(on: root)
        addHZOCloth(on: root)
        addHZOBase(on: root)
        addHZOShadow(on: root)
        polishSoftBitSoapBarnMossCrestMaterials(on: root)
    }

    private static func addHZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitSoapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZOStems(on root: SCNNode) {
        if root.childNode(withName: "htHZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitSoapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitSoapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZOBees(on root: SCNNode) {
        if root.childNode(withName: "htHZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitSoapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZODew(on root: SCNNode) {
        if root.childNode(withName: "htHZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitSoapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitSoapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitSoapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZOStone(on root: SCNNode) {
        if root.childNode(withName: "htHZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitSoapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSoapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSoapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZOBase(on root: SCNNode) {
        if root.childNode(withName: "htHZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSoapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSoapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitSoapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
