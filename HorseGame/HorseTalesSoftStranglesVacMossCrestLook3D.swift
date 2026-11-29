import SceneKit
import UIKit

/// Soft HT SoftStranglesVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStranglesVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKOBlooms(on: root)
        addCKOStems(on: root)
        addCKOLeaves(on: root)
        addCKOBees(on: root)
        addCKODew(on: root)
        addCKOGrass(on: root)
        addCKOButterfly(on: root)
        addCKOStone(on: root)
        addCKOSoil(on: root)
        addCKOCloth(on: root)
        addCKOBase(on: root)
        addCKOShadow(on: root)
        polishSoftStranglesVacMossCrestMaterials(on: root)
    }

    private static func addCKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStranglesVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKOStems(on root: SCNNode) {
        if root.childNode(withName: "htCKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStranglesVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStranglesVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKOBees(on root: SCNNode) {
        if root.childNode(withName: "htCKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStranglesVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKODew(on root: SCNNode) {
        if root.childNode(withName: "htCKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStranglesVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStranglesVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStranglesVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKOStone(on root: SCNNode) {
        if root.childNode(withName: "htCKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStranglesVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStranglesVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStranglesVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKOBase(on root: SCNNode) {
        if root.childNode(withName: "htCKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStranglesVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStranglesVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStranglesVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
