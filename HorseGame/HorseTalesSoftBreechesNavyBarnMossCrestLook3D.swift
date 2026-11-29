import SceneKit
import UIKit

/// Soft HT SoftBreechesNavyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesNavyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIOBlooms(on: root)
        addIIOStems(on: root)
        addIIOLeaves(on: root)
        addIIOBees(on: root)
        addIIODew(on: root)
        addIIOGrass(on: root)
        addIIOButterfly(on: root)
        addIIOStone(on: root)
        addIIOSoil(on: root)
        addIIOCloth(on: root)
        addIIOBase(on: root)
        addIIOShadow(on: root)
        polishSoftBreechesNavyBarnMossCrestMaterials(on: root)
    }

    private static func addIIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesNavyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIOStems(on root: SCNNode) {
        if root.childNode(withName: "htIIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesNavyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesNavyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIOBees(on root: SCNNode) {
        if root.childNode(withName: "htIIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesNavyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIODew(on root: SCNNode) {
        if root.childNode(withName: "htIIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesNavyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesNavyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesNavyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIOStone(on root: SCNNode) {
        if root.childNode(withName: "htIIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesNavyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesNavyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesNavyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIOBase(on root: SCNNode) {
        if root.childNode(withName: "htIIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesNavyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesNavyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesNavyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
