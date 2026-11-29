import SceneKit
import UIKit

/// Soft HT SoftTubeTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJROBlooms(on: root)
        addJROStems(on: root)
        addJROLeaves(on: root)
        addJROBees(on: root)
        addJRODew(on: root)
        addJROGrass(on: root)
        addJROButterfly(on: root)
        addJROStone(on: root)
        addJROSoil(on: root)
        addJROCloth(on: root)
        addJROBase(on: root)
        addJROShadow(on: root)
        polishSoftTubeTagBarnMossCrestMaterials(on: root)
    }

    private static func addJROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJROStems(on root: SCNNode) {
        if root.childNode(withName: "htJROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJROBees(on root: SCNNode) {
        if root.childNode(withName: "htJROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRODew(on root: SCNNode) {
        if root.childNode(withName: "htJRODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJROGrass(on root: SCNNode) {
        if root.childNode(withName: "htJROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJROStone(on root: SCNNode) {
        if root.childNode(withName: "htJROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJROSoil(on root: SCNNode) {
        if root.childNode(withName: "htJROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJROCloth(on root: SCNNode) {
        if root.childNode(withName: "htJROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJROBase(on root: SCNNode) {
        if root.childNode(withName: "htJROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJROShadow(on root: SCNNode) {
        if root.childNode(withName: "htJROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJROShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
