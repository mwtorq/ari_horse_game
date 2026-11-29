import SceneKit
import UIKit

/// Soft HT SoftShaftTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGIBlooms(on: root)
        addKGIStems(on: root)
        addKGILeaves(on: root)
        addKGIBees(on: root)
        addKGIDew(on: root)
        addKGIGrass(on: root)
        addKGIButterfly(on: root)
        addKGIStone(on: root)
        addKGISoil(on: root)
        addKGICloth(on: root)
        addKGIBase(on: root)
        addKGIShadow(on: root)
        polishSoftShaftTagBarnMossCrestMaterials(on: root)
    }

    private static func addKGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGIStems(on root: SCNNode) {
        if root.childNode(withName: "htKGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGIBees(on root: SCNNode) {
        if root.childNode(withName: "htKGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGIDew(on root: SCNNode) {
        if root.childNode(withName: "htKGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGIStone(on root: SCNNode) {
        if root.childNode(withName: "htKGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGISoil(on root: SCNNode) {
        if root.childNode(withName: "htKGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGICloth(on root: SCNNode) {
        if root.childNode(withName: "htKGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGIBase(on root: SCNNode) {
        if root.childNode(withName: "htKGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
