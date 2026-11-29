import SceneKit
import UIKit

/// Soft HT SoftBannerWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUOBlooms(on: root)
        addIUOStems(on: root)
        addIUOLeaves(on: root)
        addIUOBees(on: root)
        addIUODew(on: root)
        addIUOGrass(on: root)
        addIUOButterfly(on: root)
        addIUOStone(on: root)
        addIUOSoil(on: root)
        addIUOCloth(on: root)
        addIUOBase(on: root)
        addIUOShadow(on: root)
        polishSoftBannerWashBarnMossCrestMaterials(on: root)
    }

    private static func addIUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUOStems(on root: SCNNode) {
        if root.childNode(withName: "htIUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUOBees(on root: SCNNode) {
        if root.childNode(withName: "htIUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUODew(on root: SCNNode) {
        if root.childNode(withName: "htIUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUOStone(on root: SCNNode) {
        if root.childNode(withName: "htIUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUOBase(on root: SCNNode) {
        if root.childNode(withName: "htIUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
