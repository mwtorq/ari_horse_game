import SceneKit
import UIKit

/// Soft HT SoftStoryCircleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoryCircleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWkoBlooms(on: root)
        addWkoStems(on: root)
        addWkoLeaves(on: root)
        addWkoBees(on: root)
        addWkoDew(on: root)
        addWkoGrass(on: root)
        addWkoButterfly(on: root)
        addWkoStone(on: root)
        addWkoSoil(on: root)
        addWkoCloth(on: root)
        addWkoBase(on: root)
        addWkoShadow(on: root)
        polishSoftStoryCircleMossCrestMaterials(on: root)
    }

    private static func addWkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoryCircleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkoStems(on root: SCNNode) {
        if root.childNode(withName: "htWkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoryCircleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoryCircleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWkoBees(on root: SCNNode) {
        if root.childNode(withName: "htWkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoryCircleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkoDew(on root: SCNNode) {
        if root.childNode(withName: "htWkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoryCircleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htWkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoryCircleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoryCircleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkoStone(on root: SCNNode) {
        if root.childNode(withName: "htWkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoryCircleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htWkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStoryCircleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htWkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStoryCircleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkoBase(on root: SCNNode) {
        if root.childNode(withName: "htWkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStoryCircleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htWkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkoShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStoryCircleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoryCircleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
