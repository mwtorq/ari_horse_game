import SceneKit
import UIKit

/// Soft HT SoftChapsDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHIBlooms(on: root)
        addIHIStems(on: root)
        addIHILeaves(on: root)
        addIHIBees(on: root)
        addIHIDew(on: root)
        addIHIGrass(on: root)
        addIHIButterfly(on: root)
        addIHIStone(on: root)
        addIHISoil(on: root)
        addIHICloth(on: root)
        addIHIBase(on: root)
        addIHIShadow(on: root)
        polishSoftChapsDryBarnMossCrestMaterials(on: root)
    }

    private static func addIHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHIStems(on root: SCNNode) {
        if root.childNode(withName: "htIHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHIBees(on root: SCNNode) {
        if root.childNode(withName: "htIHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHIDew(on root: SCNNode) {
        if root.childNode(withName: "htIHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHIStone(on root: SCNNode) {
        if root.childNode(withName: "htIHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHISoil(on root: SCNNode) {
        if root.childNode(withName: "htIHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHICloth(on root: SCNNode) {
        if root.childNode(withName: "htIHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHIBase(on root: SCNNode) {
        if root.childNode(withName: "htIHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
