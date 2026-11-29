import SceneKit
import UIKit

/// Soft HT SoftSpurPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICABlooms(on: root)
        addICAStems(on: root)
        addICALeaves(on: root)
        addICABees(on: root)
        addICADew(on: root)
        addICAGrass(on: root)
        addICAButterfly(on: root)
        addICAStone(on: root)
        addICASoil(on: root)
        addICACloth(on: root)
        addICABase(on: root)
        addICAShadow(on: root)
        polishSoftSpurPegBarnMossCrestMaterials(on: root)
    }

    private static func addICABlooms(on root: SCNNode) {
        if root.childNode(withName: "htICABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICAStems(on root: SCNNode) {
        if root.childNode(withName: "htICAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICALeaves(on root: SCNNode) {
        if root.childNode(withName: "htICALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICABees(on root: SCNNode) {
        if root.childNode(withName: "htICABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICADew(on root: SCNNode) {
        if root.childNode(withName: "htICADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICAGrass(on root: SCNNode) {
        if root.childNode(withName: "htICAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICAStone(on root: SCNNode) {
        if root.childNode(withName: "htICAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICASoil(on root: SCNNode) {
        if root.childNode(withName: "htICASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICACloth(on root: SCNNode) {
        if root.childNode(withName: "htICACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICABase(on root: SCNNode) {
        if root.childNode(withName: "htICABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICAShadow(on root: SCNNode) {
        if root.childNode(withName: "htICAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
