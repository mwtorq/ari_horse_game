import SceneKit
import UIKit

/// Soft HT SoftHelmetSchoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetSchoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKIBlooms(on: root)
        addFKIStems(on: root)
        addFKILeaves(on: root)
        addFKIBees(on: root)
        addFKIDew(on: root)
        addFKIGrass(on: root)
        addFKIButterfly(on: root)
        addFKIStone(on: root)
        addFKISoil(on: root)
        addFKICloth(on: root)
        addFKIBase(on: root)
        addFKIShadow(on: root)
        polishSoftHelmetSchoolMossCrestMaterials(on: root)
    }

    private static func addFKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetSchoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKIStems(on root: SCNNode) {
        if root.childNode(withName: "htFKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetSchoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetSchoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKIBees(on root: SCNNode) {
        if root.childNode(withName: "htFKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetSchoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKIDew(on root: SCNNode) {
        if root.childNode(withName: "htFKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetSchoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetSchoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetSchoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKIStone(on root: SCNNode) {
        if root.childNode(withName: "htFKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetSchoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKISoil(on root: SCNNode) {
        if root.childNode(withName: "htFKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetSchoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKICloth(on root: SCNNode) {
        if root.childNode(withName: "htFKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetSchoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKIBase(on root: SCNNode) {
        if root.childNode(withName: "htFKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetSchoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetSchoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetSchoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
