import SceneKit
import UIKit

/// Soft HT mailbox accents at house — box, post, flag, parcels, milk crate, notice board.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMailboxLook3D {

    static func applyAll(on root: SCNNode) {
        addMailbox(on: root)
        addMailFlag(on: root)
        addParcelStack(on: root)
        addMilkCrate(on: root)
        addNoticeBoard(on: root)
        addPaperTube(on: root)
        addStampJar(on: root)
        addLetterSlot(on: root)
        addPostCap(on: root)
        addAddressPlate(on: root)
        addWelcomeMat(on: root)
        addBirdGuard(on: root)
        polishMailboxMaterials(on: root)
    }

    private static func addMailbox(on root: SCNNode) {
        if root.childNode(withName: "htMailbox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMailbox"
        let p = WorldCoords3D.place(.house)
        let box = GeometryKit3D.ranchMailbox()
        box.position = SCNVector3(p.x + 4.0, 0, p.z + 3.5)
        group.addChildNode(box); root.addChildNode(group)
    }

    private static func addMailFlag(on root: SCNNode) {
        if root.childNode(withName: "htMailFlag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMailFlag"
        let p = WorldCoords3D.place(.house)
        let flag = GeometryKit3D.mailboxFlag()
        flag.position = SCNVector3(p.x + 4.35, 1.35, p.z + 3.5)
        group.addChildNode(flag); root.addChildNode(group)
    }

    private static func addParcelStack(on root: SCNNode) {
        if root.childNode(withName: "htParcels", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htParcels"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let parcel = GeometryKit3D.mailParcel(index: i)
            parcel.position = SCNVector3(p.x + 3.3 + Float(i) * 0.35, 0, p.z + 3.2)
            group.addChildNode(parcel)
        }
        root.addChildNode(group)
    }

    private static func addMilkCrate(on root: SCNNode) {
        if root.childNode(withName: "htMailMilk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMailMilk"
        let p = WorldCoords3D.place(.house)
        let crate = GeometryKit3D.doorstepMilkCrate()
        crate.position = SCNVector3(p.x + 3.5, 0, p.z + 4.0)
        group.addChildNode(crate); root.addChildNode(group)
    }

    private static func addNoticeBoard(on root: SCNNode) {
        if root.childNode(withName: "htMailNotice", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMailNotice"
        let p = WorldCoords3D.place(.house)
        let board = GeometryKit3D.mailNoticeBoard()
        board.position = SCNVector3(p.x + 5.0, 1.2, p.z + 3.0)
        group.addChildNode(board); root.addChildNode(group)
    }

    private static func addPaperTube(on root: SCNNode) {
        if root.childNode(withName: "htPaperTube", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaperTube"
        let p = WorldCoords3D.place(.house)
        let tube = GeometryKit3D.newspaperTube()
        tube.position = SCNVector3(p.x + 4.0, 0.9, p.z + 3.2)
        group.addChildNode(tube); root.addChildNode(group)
    }

    private static func addStampJar(on root: SCNNode) {
        if root.childNode(withName: "htStampJar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStampJar"
        let p = WorldCoords3D.place(.house)
        let jar = GeometryKit3D.stampJar()
        jar.position = SCNVector3(p.x + 4.5, 1.15, p.z + 3.3)
        group.addChildNode(jar); root.addChildNode(group)
    }

    private static func addLetterSlot(on root: SCNNode) {
        if root.childNode(withName: "htLetterSlot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLetterSlot"
        let p = WorldCoords3D.place(.house)
        let slot = GeometryKit3D.mailboxLetterSlot()
        slot.position = SCNVector3(p.x + 4.0, 1.15, p.z + 3.7)
        group.addChildNode(slot); root.addChildNode(group)
    }

    private static func addPostCap(on root: SCNNode) {
        if root.childNode(withName: "htMailPostCap", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMailPostCap"
        let p = WorldCoords3D.place(.house)
        let cap = GeometryKit3D.mailboxPostCap()
        cap.position = SCNVector3(p.x + 4.0, 1.55, p.z + 3.5)
        group.addChildNode(cap); root.addChildNode(group)
    }

    private static func addAddressPlate(on root: SCNNode) {
        if root.childNode(withName: "htAddressPlate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAddressPlate"
        let p = WorldCoords3D.place(.house)
        let plate = GeometryKit3D.mailboxAddressPlate()
        plate.position = SCNVector3(p.x + 4.0, 0.7, p.z + 3.65)
        group.addChildNode(plate); root.addChildNode(group)
    }

    private static func addWelcomeMat(on root: SCNNode) {
        if root.childNode(withName: "htWelcomeMat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWelcomeMat"
        let p = WorldCoords3D.place(.house)
        let mat = GeometryKit3D.welcomeDoorMat()
        mat.position = SCNVector3(p.x + 2.5, 0.02, p.z + 2.5)
        group.addChildNode(mat); root.addChildNode(group)
    }

    private static func addBirdGuard(on root: SCNNode) {
        if root.childNode(withName: "htBirdGuard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdGuard"
        let p = WorldCoords3D.place(.house)
        let birdG = GeometryKit3D.mailboxBirdGuard()
        birdG.position = SCNVector3(p.x + 4.0, 1.5, p.z + 3.5)
        group.addChildNode(birdG); root.addChildNode(group)
    }

    private static func polishMailboxMaterials(on root: SCNNode) {
        let names = [
            "htMailbox", "htMailFlag", "htParcels", "htMailMilk",
            "htMailNotice", "htPaperTube", "htStampJar", "htLetterSlot",
            "htMailPostCap", "htAddressPlate", "htWelcomeMat", "htBirdGuard",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.85)
                    mat.metalness.contents = NSNumber(value: 0.08)
                }
            }
        }
    }
}
