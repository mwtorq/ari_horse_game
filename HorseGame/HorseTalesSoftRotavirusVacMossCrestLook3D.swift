import SceneKit
import UIKit

/// Soft HT SoftRotavirusVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotavirusVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKWBlooms(on: root)
        addCKWStems(on: root)
        addCKWLeaves(on: root)
        addCKWBees(on: root)
        addCKWDew(on: root)
        addCKWGrass(on: root)
        addCKWButterfly(on: root)
        addCKWStone(on: root)
        addCKWSoil(on: root)
        addCKWCloth(on: root)
        addCKWBase(on: root)
        addCKWShadow(on: root)
        polishSoftRotavirusVacMossCrestMaterials(on: root)
    }

    private static func addCKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotavirusVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKWStems(on root: SCNNode) {
        if root.childNode(withName: "htCKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotavirusVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotavirusVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKWBees(on root: SCNNode) {
        if root.childNode(withName: "htCKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotavirusVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKWDew(on root: SCNNode) {
        if root.childNode(withName: "htCKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotavirusVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotavirusVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotavirusVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKWStone(on root: SCNNode) {
        if root.childNode(withName: "htCKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotavirusVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotavirusVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotavirusVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKWBase(on root: SCNNode) {
        if root.childNode(withName: "htCKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotavirusVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotavirusVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotavirusVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
