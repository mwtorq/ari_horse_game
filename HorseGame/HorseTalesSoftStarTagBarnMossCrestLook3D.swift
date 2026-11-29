import SceneKit
import UIKit

/// Soft HT SoftStarTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQIBlooms(on: root)
        addJQIStems(on: root)
        addJQILeaves(on: root)
        addJQIBees(on: root)
        addJQIDew(on: root)
        addJQIGrass(on: root)
        addJQIButterfly(on: root)
        addJQIStone(on: root)
        addJQISoil(on: root)
        addJQICloth(on: root)
        addJQIBase(on: root)
        addJQIShadow(on: root)
        polishSoftStarTagBarnMossCrestMaterials(on: root)
    }

    private static func addJQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQIStems(on root: SCNNode) {
        if root.childNode(withName: "htJQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQIBees(on root: SCNNode) {
        if root.childNode(withName: "htJQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQIDew(on root: SCNNode) {
        if root.childNode(withName: "htJQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQIStone(on root: SCNNode) {
        if root.childNode(withName: "htJQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQISoil(on root: SCNNode) {
        if root.childNode(withName: "htJQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQICloth(on root: SCNNode) {
        if root.childNode(withName: "htJQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQIBase(on root: SCNNode) {
        if root.childNode(withName: "htJQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
