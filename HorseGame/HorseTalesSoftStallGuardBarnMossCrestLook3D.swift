import SceneKit
import UIKit

/// Soft HT SoftStallGuardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallGuardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQOBlooms(on: root)
        addFQOStems(on: root)
        addFQOLeaves(on: root)
        addFQOBees(on: root)
        addFQODew(on: root)
        addFQOGrass(on: root)
        addFQOButterfly(on: root)
        addFQOStone(on: root)
        addFQOSoil(on: root)
        addFQOCloth(on: root)
        addFQOBase(on: root)
        addFQOShadow(on: root)
        polishSoftStallGuardBarnMossCrestMaterials(on: root)
    }

    private static func addFQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallGuardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQOStems(on root: SCNNode) {
        if root.childNode(withName: "htFQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallGuardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallGuardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQOBees(on root: SCNNode) {
        if root.childNode(withName: "htFQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallGuardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQODew(on root: SCNNode) {
        if root.childNode(withName: "htFQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallGuardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallGuardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallGuardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQOStone(on root: SCNNode) {
        if root.childNode(withName: "htFQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallGuardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallGuardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallGuardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQOBase(on root: SCNNode) {
        if root.childNode(withName: "htFQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallGuardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallGuardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallGuardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
