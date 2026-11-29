import SceneKit
import UIKit

/// Soft HT SoftChapsBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGOBlooms(on: root)
        addIGOStems(on: root)
        addIGOLeaves(on: root)
        addIGOBees(on: root)
        addIGODew(on: root)
        addIGOGrass(on: root)
        addIGOButterfly(on: root)
        addIGOStone(on: root)
        addIGOSoil(on: root)
        addIGOCloth(on: root)
        addIGOBase(on: root)
        addIGOShadow(on: root)
        polishSoftChapsBagBarnMossCrestMaterials(on: root)
    }

    private static func addIGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGOStems(on root: SCNNode) {
        if root.childNode(withName: "htIGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGOBees(on root: SCNNode) {
        if root.childNode(withName: "htIGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGODew(on root: SCNNode) {
        if root.childNode(withName: "htIGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGOStone(on root: SCNNode) {
        if root.childNode(withName: "htIGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGOBase(on root: SCNNode) {
        if root.childNode(withName: "htIGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
