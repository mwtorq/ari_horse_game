import SceneKit
import UIKit

/// Soft HT SoftEarthwormBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarthwormBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGVBlooms(on: root)
        addBGVStems(on: root)
        addBGVLeaves(on: root)
        addBGVBees(on: root)
        addBGVDew(on: root)
        addBGVGrass(on: root)
        addBGVButterfly(on: root)
        addBGVStone(on: root)
        addBGVSoil(on: root)
        addBGVCloth(on: root)
        addBGVBase(on: root)
        addBGVShadow(on: root)
        polishSoftEarthwormBedMossCrestMaterials(on: root)
    }

    private static func addBGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarthwormBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGVStems(on root: SCNNode) {
        if root.childNode(withName: "htBGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarthwormBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarthwormBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGVBees(on root: SCNNode) {
        if root.childNode(withName: "htBGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarthwormBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGVDew(on root: SCNNode) {
        if root.childNode(withName: "htBGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarthwormBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarthwormBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarthwormBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGVStone(on root: SCNNode) {
        if root.childNode(withName: "htBGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarthwormBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEarthwormBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEarthwormBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGVBase(on root: SCNNode) {
        if root.childNode(withName: "htBGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEarthwormBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEarthwormBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarthwormBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
