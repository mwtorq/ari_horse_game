import SceneKit
import UIKit

/// Soft HT SoftChassisBlackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChassisBlackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQSBlooms(on: root)
        addEQSStems(on: root)
        addEQSLeaves(on: root)
        addEQSBees(on: root)
        addEQSDew(on: root)
        addEQSGrass(on: root)
        addEQSButterfly(on: root)
        addEQSStone(on: root)
        addEQSSoil(on: root)
        addEQSCloth(on: root)
        addEQSBase(on: root)
        addEQSShadow(on: root)
        polishSoftChassisBlackMossCrestMaterials(on: root)
    }

    private static func addEQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChassisBlackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQSStems(on root: SCNNode) {
        if root.childNode(withName: "htEQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChassisBlackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChassisBlackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQSBees(on root: SCNNode) {
        if root.childNode(withName: "htEQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChassisBlackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQSDew(on root: SCNNode) {
        if root.childNode(withName: "htEQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChassisBlackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChassisBlackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChassisBlackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQSStone(on root: SCNNode) {
        if root.childNode(withName: "htEQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChassisBlackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChassisBlackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChassisBlackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQSBase(on root: SCNNode) {
        if root.childNode(withName: "htEQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChassisBlackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChassisBlackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChassisBlackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
